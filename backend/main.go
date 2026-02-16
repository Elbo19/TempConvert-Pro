package main

import (
	"context"
	"encoding/json"
	"fmt"
	"log"
	"net"
	"net/http"

	pb "tempconv/proto"

	"github.com/improbable-eng/grpc-web/go/grpcweb"
	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/reflection"
	"google.golang.org/grpc/status"
)

// server implements the TemperatureConversionService
type server struct {
	pb.UnimplementedTemperatureConversionServiceServer
}

// Convert implements the temperature conversion RPC
func (s *server) Convert(ctx context.Context, req *pb.ConvertRequest) (*pb.ConvertResponse, error) {
	log.Printf("Convert called: %.2f %s -> %s", req.Value, req.FromUnit, req.ToUnit)

	var result float64
	var err error

	fromUnit := normalizeUnit(req.FromUnit)
	toUnit := normalizeUnit(req.ToUnit)

	// Validate units
	if !isValidUnit(fromUnit) || !isValidUnit(toUnit) {
		return nil, status.Errorf(codes.InvalidArgument, "Invalid unit. Supported units: Celsius, Fahrenheit, Kelvin")
	}

	// Perform conversion
	switch {
	case fromUnit == "celsius" && toUnit == "fahrenheit":
		result = celsiusToFahrenheit(req.Value)
	case fromUnit == "fahrenheit" && toUnit == "celsius":
		result = fahrenheitToCelsius(req.Value)
	case fromUnit == "celsius" && toUnit == "kelvin":
		result = celsiusToKelvin(req.Value)
	case fromUnit == "kelvin" && toUnit == "celsius":
		result = kelvinToCelsius(req.Value)
	case fromUnit == "fahrenheit" && toUnit == "kelvin":
		result = fahrenheitToKelvin(req.Value)
	case fromUnit == "kelvin" && toUnit == "fahrenheit":
		result = kelvinToFahrenheit(req.Value)
	case fromUnit == toUnit:
		result = req.Value
	default:
		return nil, status.Errorf(codes.InvalidArgument, "Conversion from %s to %s not supported", fromUnit, toUnit)
	}

	response := &pb.ConvertResponse{
		Result:        result,
		FromUnit:      req.FromUnit,
		ToUnit:        req.ToUnit,
		OriginalValue: req.Value,
	}

	log.Printf("Conversion result: %.2f", result)
	return response, err
}

// GetSupportedUnits returns the list of supported temperature units
func (s *server) GetSupportedUnits(ctx context.Context, req *pb.Empty) (*pb.SupportedUnitsResponse, error) {
	log.Println("GetSupportedUnits called")
	return &pb.SupportedUnitsResponse{
		Units: []string{"Celsius", "Fahrenheit", "Kelvin"},
	}, nil
}

// Conversion functions
func celsiusToFahrenheit(celsius float64) float64 {
	return (celsius * 9 / 5) + 32
}

func fahrenheitToCelsius(fahrenheit float64) float64 {
	return (fahrenheit - 32) * 5 / 9
}

func celsiusToKelvin(celsius float64) float64 {
	return celsius + 273.15
}

func kelvinToCelsius(kelvin float64) float64 {
	return kelvin - 273.15
}

func fahrenheitToKelvin(fahrenheit float64) float64 {
	return celsiusToKelvin(fahrenheitToCelsius(fahrenheit))
}

func kelvinToFahrenheit(kelvin float64) float64 {
	return celsiusToFahrenheit(kelvinToCelsius(kelvin))
}

// Helper functions
func normalizeUnit(unit string) string {
	switch unit {
	case "Celsius", "celsius", "C", "c":
		return "celsius"
	case "Fahrenheit", "fahrenheit", "F", "f":
		return "fahrenheit"
	case "Kelvin", "kelvin", "K", "k":
		return "kelvin"
	default:
		return unit
	}
}

func isValidUnit(unit string) bool {
	return unit == "celsius" || unit == "fahrenheit" || unit == "kelvin"
}

// REST endpoint handler
type ConvertRequestREST struct {
	Value    float64 `json:"value"`
	FromUnit string  `json:"from_unit"`
	ToUnit   string  `json:"to_unit"`
}

type ConvertResponseREST struct {
	Result        float64 `json:"result"`
	FromUnit      string  `json:"from_unit"`
	ToUnit        string  `json:"to_unit"`
	OriginalValue float64 `json:"original_value"`
}

func handleConvert(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")

	var req ConvertRequestREST
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		w.WriteHeader(http.StatusBadRequest)
		json.NewEncoder(w).Encode(map[string]string{"error": "Invalid request body"})
		return
	}

	// Use the gRPC server logic
	srv := &server{}
	grpcReq := &pb.ConvertRequest{
		Value:    req.Value,
		FromUnit: req.FromUnit,
		ToUnit:   req.ToUnit,
	}

	grpcResp, err := srv.Convert(context.Background(), grpcReq)
	if err != nil {
		w.WriteHeader(http.StatusBadRequest)
		json.NewEncoder(w).Encode(map[string]string{"error": err.Error()})
		return
	}

	resp := ConvertResponseREST{
		Result:        grpcResp.Result,
		FromUnit:      grpcResp.FromUnit,
		ToUnit:        grpcResp.ToUnit,
		OriginalValue: grpcResp.OriginalValue,
	}

	json.NewEncoder(w).Encode(resp)
}

func main() {
	grpcPort := ":50051"
	httpPort := ":8080"

	// Create gRPC server
	grpcServer := grpc.NewServer()
	pb.RegisterTemperatureConversionServiceServer(grpcServer, &server{})
	reflection.Register(grpcServer)

	// Wrap gRPC server with gRPC-Web
	wrappedGrpc := grpcweb.WrapServer(grpcServer,
		grpcweb.WithCorsForRegisteredEndpointsOnly(false),
		grpcweb.WithOriginFunc(func(origin string) bool {
			return true // Allow all origins for development
		}),
	)

	// HTTP handler that routes gRPC-Web and gRPC traffic
	httpServer := &http.Server{
		Addr: httpPort,
		Handler: http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
			// CORS headers
			w.Header().Set("Access-Control-Allow-Origin", "*")
			w.Header().Set("Access-Control-Allow-Methods", "POST, GET, OPTIONS")
			w.Header().Set("Access-Control-Allow-Headers", "Content-Type")

			if r.Method == "OPTIONS" {
				w.WriteHeader(http.StatusOK)
				return
			}

			if wrappedGrpc.IsGrpcWebRequest(r) {
				wrappedGrpc.ServeHTTP(w, r)
			} else if r.URL.Path == "/convert" && r.Method == "POST" {
				// REST endpoint for Flutter web
				handleConvert(w, r)
			} else {
				// Handle regular HTTP requests
				w.Header().Set("Content-Type", "text/plain")
				w.Write([]byte("Temperature Conversion gRPC-Web Server\n"))
			}
		}),
	}

	// Start pure gRPC server in background
	go func() {
		lis, err := net.Listen("tcp", grpcPort)
		if err != nil {
			log.Fatalf("Failed to listen on gRPC port %s: %v", grpcPort, err)
		}
		log.Printf("gRPC server listening on %s", grpcPort)
		if err := grpcServer.Serve(lis); err != nil {
			log.Fatalf("Failed to serve gRPC: %v", err)
		}
	}()

	// Start gRPC-Web server
	fmt.Printf("gRPC-Web server listening on %s\n", httpPort)
	log.Printf("Starting Temperature Conversion gRPC-Web server on %s", httpPort)

	if err := httpServer.ListenAndServe(); err != nil {
		log.Fatalf("Failed to serve HTTP: %v", err)
	}
}
