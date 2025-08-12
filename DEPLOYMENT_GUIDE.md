# Result Analysis Application - Deployment Guide

## Overview
This is a Flask application for analyzing student result PDFs with support for multiple university formats.

## Features
- PDF result parsing for JNTUK and Autonomous formats
- Web interface for file upload and analysis
- Firebase integration (optional)
- Batch processing capabilities
- RESTful API endpoints

## Local Development

### Prerequisites
- Python 3.12+
- Docker (for containerized deployment)

### Setup
1. Clone the repository
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
3. Run the application:
   ```bash
   python app.py
   ```

The application will be available at `http://localhost:5000`

## Docker Deployment

### Build the Docker image:
```bash
docker build -t result-analysis-app .
```

### Run the container:
```bash
docker run -p 5000:5000 result-analysis-app
```

## Deploy to Render

### Method 1: Using Render Dashboard
1. Go to [Render Dashboard](https://dashboard.render.com)
2. Click "New" → "Web Service"
3. Connect your GitHub repository
4. Configure the service:
   - **Name**: `result-analysis-app`
   - **Environment**: `Docker`
   - **Plan**: `Free` (or your preferred plan)
   - **Dockerfile Path**: `./Dockerfile`
   - **Health Check Path**: `/`

### Method 2: Using render.yaml (Infrastructure as Code)
1. Ensure `render.yaml` is in your repository root
2. Connect your repository to Render
3. Render will automatically detect and deploy using the configuration

### Environment Variables
The following environment variables can be configured in Render:
- `FLASK_ENV`: Set to `production`
- `WEB_CONCURRENCY`: Number of worker processes (default: 1)
- `PORT`: Automatically set by Render

### Firebase Configuration (Optional)
If you want to enable Firebase features:
1. Add your `serviceAccount.json` file to the repository (ensure it's in .gitignore for security)
2. Or set Firebase credentials as environment variables in Render

## API Endpoints

### Authentication
- `POST /api/auth/login` - User login
- `POST /api/auth/logout` - User logout

### File Processing
- `POST /api/upload` - Upload and process PDF files
- `GET /api/progress/<upload_id>` - Check processing progress
- `GET /api/data-files` - List processed data files

### Health Check
- `GET /` - Health check endpoint (redirects to admin)
- `GET /admin` - Admin interface

## File Structure
```
├── app.py                 # Main Flask application
├── requirements.txt       # Python dependencies
├── Dockerfile            # Docker configuration
├── render.yaml           # Render deployment configuration
├── gunicorn.conf.py      # Gunicorn configuration
├── parser/               # PDF parsing modules
├── static/               # Static assets
├── templates/            # HTML templates
├── data/                 # Processed data storage
└── temp/                 # Temporary file storage
```

## Security Notes
- The application includes basic authentication
- File uploads are validated for type and size
- Temporary files are automatically cleaned up
- Firebase credentials should be kept secure

## Production Considerations
- Uses Gunicorn WSGI server for production
- Health checks configured for container orchestration
- Proper logging and error handling
- File upload limits and validation

## Troubleshooting

### Common Issues
1. **Port binding issues**: Ensure PORT environment variable is set correctly
2. **File permission issues**: Check that temp/ and data/ directories are writable
3. **Memory issues**: Consider increasing the plan on Render for larger PDF processing

### Logs
Check application logs in Render dashboard under your service → Logs tab

## Support
For issues and questions, check the application logs and ensure all dependencies are properly installed.
