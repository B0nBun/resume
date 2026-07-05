#import "@preview/basic-resume:0.2.9": resume, edu, work, project

#let translation-file = sys.inputs.at("translation-file")
#let language = sys.inputs.at("lang")
#let translation = yaml(translation-file)

#show: resume.with(
  author: translation.name,
  location: translation.location,
  email: "ratmir.gusiakov@yandex.ru",
  github: "github.com/B0nBun",
  phone: "+7 (987) 287-00-09",
  paper: "a4",
  author-position: center,
  personal-info-position: center,
  lang: language,
)

== #translation.education.header

#edu(
  institution: translation.education.institution,
  location: translation.education.location,
  dates: [#translation.education.dates.at(0) - #translation.education.dates.at(1)],
  degree: translation.education.degree,
)

== #translation.work.header

#for item in translation.work.list {
  work(
    title: item.position,
    company: item.name,
    dates: [#item.dates.at(0) - #item.dates.at(1)]
  )
  list(..item.bullets)
}

== #translation.projects.header

#for item in translation.projects.list {
  project(
    name: item.name,
    url: item.url,
  )
  linebreak()
  item.desc
}

== #translation.skills.header 

#let languages = translation.skills.languages
#let technologies = translation.skills.technologies

- #text(languages.caption, weight: "bold"): #languages.list.join(", ")
- #text(technologies.caption, weight: "bold"): #technologies.list.join(", ")