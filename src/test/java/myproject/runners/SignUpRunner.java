package myproject.runners;

import com.intuit.karate.junit5.Karate;

class SignUpRunner {

    @Karate.Test
    Karate testSignUp() {
        return Karate.run("signup").relativeTo(getClass());
    }

}