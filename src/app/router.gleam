import app/web
import gleam/http.{Get}
import layouts/root
import lustre/element
import pages/home_page
import wisp

/// HTTP Router
///
pub fn handle_request(req: wisp.Request, ctx: web.Context) -> wisp.Response {
  use req <- web.middleware(req, ctx)

  case wisp.path_segments(req) {
    [] -> home_page(req, ctx)
    _ -> wisp.not_found()
  }
}

pub fn home_page(req: wisp.Request, ctx: web.Context) -> wisp.Response {
  use <- wisp.require_method(req, Get)
  let html = root.root_layout(req, ctx, home_page.home_page)
  wisp.html_response(element.to_document_string(html), 200)
}
