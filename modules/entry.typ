#import "@preview/fontawesome:0.5.0": *
#import "./styles.typ": *

//TODO Fix the distance between the elements
#let render-entry-icon-info(date: "", location: "") = {
    {
      if date.len() > 0{
        box({
          fa-hourglass-2()
          regular-text-style(date)
        })
      }
      h(10pt)
      if location.len() > 0{
        box({
          fa-location-dot()
          regular-text-style(location)
        })
      }
    }
}