function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);

  if (!env) {
    env = 'dev';
  }

  var baseURL=''

  var config = {
    env: env,
    baseURL:'https://api.demoblaze.com'
  }

  if (env == 'dev') {
    baseURL='https://api.demoblaze.com'
  } else if (env == 'e2e') {
    // customize
  }
  return config;
}