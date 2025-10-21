import app/web
import lustre/element
import lustre/element/html as h
import wisp

pub fn home_page(_req: wisp.Request, _ctx: web.Context) -> element.Element(a) {
  h.p([], [h.text("Welcome on this magnificent web page.")])
}
