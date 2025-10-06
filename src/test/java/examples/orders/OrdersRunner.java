package examples.orders;

import com.intuit.karate.junit5.Karate;

public class OrdersRunner {
    @Karate.Test
    Karate testOrders() {
        Karate.run("validateorder").relativeTo(getClass());
        return Karate.run("orders").relativeTo(getClass());
    }
}
