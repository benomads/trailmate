package com.trailmate.service;

import com.trailmate.dto.WeatherDTO;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.Map;

@Service
public class WeatherService {

    @Value("${weather.api.key:demo_key}")
    private String apiKey;

    private final RestTemplate restTemplate = new RestTemplate();

    public WeatherDTO getWeather(double lat, double lng) {
        String url = String.format(
                "https://api.openweathermap.org/data/2.5/weather?lat=%s&lon=%s&appid=%s&units=metric&lang=ru",
                lat, lng, apiKey
        );

        @SuppressWarnings("unchecked")
        Map<String, Object> response = restTemplate.getForObject(url, Map.class);

        if (response == null) {
            throw new RuntimeException("Weather API returned empty response");
        }

        WeatherDTO dto = new WeatherDTO();

        @SuppressWarnings("unchecked")
        Map<String, Object> main = (Map<String, Object>) response.get("main");
        if (main != null) {
            dto.setTemperature(((Number) main.get("temp")).doubleValue());
            dto.setHumidity(((Number) main.get("humidity")).intValue());
        }

        @SuppressWarnings("unchecked")
        java.util.List<Map<String, Object>> weatherList = (java.util.List<Map<String, Object>>) response.get("weather");
        if (weatherList != null && !weatherList.isEmpty()) {
            Map<String, Object> weather = weatherList.get(0);
            dto.setDescription((String) weather.get("description"));
            dto.setIcon((String) weather.get("icon"));
        }

        @SuppressWarnings("unchecked")
        Map<String, Object> wind = (Map<String, Object>) response.get("wind");
        if (wind != null) {
            dto.setWindSpeed(((Number) wind.get("speed")).doubleValue());
        }

        return dto;
    }
}
