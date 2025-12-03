package movie;
import java.util.List;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class MovieController {
	
	DatabaseLogic database;
	public MovieController(DatabaseLogic database) {
		this.database=database;
	}

    @GetMapping("/")
    public String loadmain() {
        return "main.jsp"; // your first page
    }

    @GetMapping("/add")
    public String addmovie() {
        return "add.jsp";
    }
    
   @PostMapping("/add")
   public String addmovie(Movie movie,RedirectAttributes attributes) {
	   database.save(movie);
	  attributes.addFlashAttribute("message","Data  Added Successfully");
	   return "redirect:/";
}
   @GetMapping("/view")
   public String viewmovies(ModelMap map, RedirectAttributes attributes) {
	   List<Movie> movies=database.getMovies();
	   if(movies.isEmpty()) {
		   attributes.addFlashAttribute("message","No Data Present");
		   return "redirect:/";
	   }
	   map.put("movies",movies);
	   return "view.jsp";
   }
   @GetMapping("delete")
   public String delete(@RequestParam("id") int id, RedirectAttributes attributes) {
	  database.delete(id);
	  attributes.addFlashAttribute("message", "Deleted Success");
	  return "redirect:/";
	  
		   
	   }
   
   @GetMapping("/edit")
   public String edit(@RequestParam("id") int id, ModelMap map) {
	   Movie movie = database.getMovie(id);
	   map.put("movie", movie);
	   return "edit.jsp";
	   }
   @GetMapping("/update-movie")
   public String update(Movie movie, RedirectAttributes attributes){
	   database.update(movie);
	   attributes.addFlashAttribute("message","Data Updated Success");
	   return "redirect:/";
	   
   }
   }
