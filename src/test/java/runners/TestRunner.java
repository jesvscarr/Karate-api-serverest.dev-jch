package runners;

import com.intuit.karate.junit5.Karate;

class TestRunner {

    @Karate.Test
    Karate testAll() {
       // return Karate.run("classpath:resources/features/usuarios/getUsuarios.feature");
      return Karate.run("classpath:resources/features/usuarios/getUsuarioById.feature");
    }
}
