# Temperature Conversion API

A simple Go HTTP server for converting temperatures between Celsius and Fahrenheit.

## Running the Server

```bash
go run main.go
```

The server will start on `http://localhost:8080`

## API Endpoints

### Convert Celsius to Fahrenheit

**GET Request:**
```bash
curl "http://localhost:8080/celsius-to-fahrenheit?temp=25"
```

**POST Request:**
```bash
curl -X POST http://localhost:8080/celsius-to-fahrenheit \
  -H "Content-Type: application/json" \
  -d '{"temperature": 25}'
```

**Response:**
```json
{
  "input": 25,
  "output": 77,
  "input_unit": "Celsius",
  "output_unit": "Fahrenheit"
}
```

### Convert Fahrenheit to Celsius

**GET Request:**
```bash
curl "http://localhost:8080/fahrenheit-to-celsius?temp=77"
```

**POST Request:**
```bash
curl -X POST http://localhost:8080/fahrenheit-to-celsius \
  -H "Content-Type: application/json" \
  -d '{"temperature": 77}'
```

**Response:**
```json
{
  "input": 77,
  "output": 25,
  "input_unit": "Fahrenheit",
  "output_unit": "Celsius"
}
```

## Calling from UI

You can call these endpoints from any UI using fetch or axios:

**JavaScript Example:**
```javascript
// Convert Celsius to Fahrenheit
fetch('http://localhost:8080/celsius-to-fahrenheit?temp=25')
  .then(response => response.json())
  .then(data => console.log(data));

// Or using POST
fetch('http://localhost:8080/celsius-to-fahrenheit', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ temperature: 25 })
})
  .then(response => response.json())
  .then(data => console.log(data));
```

## Formulas Used

- **Celsius to Fahrenheit:** `F = (C × 9/5) + 32`
- **Fahrenheit to Celsius:** `C = (F - 32) × 5/9`
