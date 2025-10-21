import app/web
import lustre/attribute as a
import lustre/element.{type Element}
import lustre/element/html as h
import wisp

pub fn root_layout(
  req: wisp.Request,
  ctx: web.Context,
  inner: fn(wisp.Request, web.Context) -> Element(a),
) -> Element(a) {
  h.html([], [
    h.head([], [
      h.title([], "Are We Gleam Yet ?"),
      h.script(
        [
          a.src("https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"),
        ],
        "",
      ),
    ]),
    h.body([], [
      h.h1([], [h.text("Are we Gleam Yet ?")]),
      h.div([], [inner(req, ctx)]),
    ]),
  ])
}

fn navigation_menu(req: wisp.Request, ctx: web.Context) -> Element(a) {
  todo
}
