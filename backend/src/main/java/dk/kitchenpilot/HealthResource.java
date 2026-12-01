package dk.kitchenpilot;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import java.time.OffsetDateTime;
import java.util.Map;

@Path("/api/v1")
@Produces(MediaType.APPLICATION_JSON)
public class HealthResource {
    @GET @Path("/health")
    public Map<String, Object> health() {
        return Map.of("status", "UP", "service", "kitchenpilot-api", "timestamp", OffsetDateTime.now());
    }

    @GET @Path("/config")
    public Map<String, Object> config() {
        return Map.of("application", "KitchenPilot", "market", "DK", "currency", "DKK", "capabilities", new String[]{"pantry", "recipes", "grocery-lists", "meal-planning"}, "pricingProviderConfigured", false, "aiProviderConfigured", false);
    }
}
