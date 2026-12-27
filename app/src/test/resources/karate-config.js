function fn() {
  return {
    baseUrl: 'http://127.0.0.1:8000',
    registration:{
        valid_email: {
          email: "pola@example.com",
          password: "polatgrv123"
          },
        invalid_email: {
           email: "polaexample.com",
           password: "polatgrv123"
          },
        password_min_limit: {
            email: "pola@example.com",
            password: "inva"
          }
    },
    profile:{
        valid_profile: {
        "first_name": "manu",
        "last_name": "pol",
        "phone_number": "20578907",
        "location": "AL",
        "linkedin_url": "https://example.com/",
        "professional_summary": "Manual QA Engineer",
        "total_experience_years": 6
       },
        updated_profile: {
            "first_name": "manumanasa",
            "last_name": "pol",
            "phone_number": "2057890767",
            "location": "AL",
            "linkedin_url": "https://example.com/",
            "professional_summary": "Manual QA Engineer",
            "total_experience_years": "5"
        }
    }
}
}