/* eslint-disable no-undef */
/* eslint-disable no-unused-vars */

/**
 * Search function
 */

 const searchInput = document.querySelector("#searchbar > input");
 const searchButton = document.querySelector("#searchbar > button");
 
 const lookup = { "/": "/", deepl: "https://deepl.com/", reddit: "https://reddit.com/", maps: "https://maps.google.com/" };
 const engine = "duckduckgo";
 const engineUrls = {
     deepl: "https://www.deepl.com/translator#-/-/",
     duckduckgo: "https://duckduckgo.com/?q=",
     ecosia: "https://www.ecosia.org/search?q=",
     google: "https://www.google.com/search?q=",
     startpage: "https://www.startpage.com/search?q=",
     youtube: "https://www.youtube.com/results?q=",
 };
 
 const isWebUrl = (value) => {
     try {
         const url = new URL(value);
         return url.protocol === "http:" || url.protocol === "https:";
     } catch {
         return false;
     }
 };
 
 const getTargetUrl = (value) => {
     if (isWebUrl(value)) return value;
     if (lookup[value]) return lookup[value];
     return engineUrls[engine] + value;
 };
 
 const search = () => {
     const value = searchInput.value;
     const targetUrl = getTargetUrl(value);
     window.open(targetUrl, "_self");
 };
 
 searchInput.onkeyup = (event) => event.key === "Enter" && search();
 searchButton.onclick = search;
 
 /**
  * inject bookmarks into html
  */
 
 const bookmarks = [
     {
        label: "Socials",
        bookmarks: [
            { label: "Youtube", url: "https://www.youtube.com" },
            { label: "Twitch", url: "https://www.twitch.tv/" },
            { label: "Drive", url: "https://drive.google.com/drive/my-drive" },
            { label: "Animeflv", url: "https://www3.animeflv.net/" },
        ],
     },
     {
        label: "University",
        bookmarks: [
            { label: "Mail", url: "https://mail.proton.me/" },
            { label: "Intranet", url: "https://intranet.upv.es/" },
            { label: "Poliformat", url: "https://poliformat.upv.es/" },
            { label: "Gitlab", url: "https://gitlab.com/" },
        ],
     },
     {
         label: "Linux stuff",
         bookmarks: [
             { label: "Rust Book", url: "https://doc.rust-lang.org/book/" },
             { label: "C Book", url: "https://math.ecnu.edu.cn/~jypan/Teaching/ParaComp/books/The%20C%20Programming%20Language%202nd.pdf" },
             { label: "Package Search", url: "https://archlinux.org/packages/" },
             { label: "Aur", url: "https://aur.archlinux.org/" },
         ],
     },
    //  {
    //      id: "ZxwBjvmrlxN1N9Sh",
    //      label: "sources",
    //      bookmarks: [
    //          { id: "FxIo5KJ5BqTpLMF7", label: "icons", url: "https://feathericons.com/" },
    //          { id: "UyngpNDUJJQyP2IC", label: "gif", url: "https://designyoutrust.com/2019/05/the-chill-and-retro-motion-pixel-art-of-motocross-saito/" },
    //          { id: "Y3hqu19ML9GCegBF", label: "@startpage", url: "https://prettycoffee.github.io/startpage" },
    //          { id: "0o4n3e3WbcNiOmCT", label: "author", url: "https://prettycoffee.github.io/" },
    //      ],
    //  },
 ];
 
 const createGroupContainer = () => {
     const container = document.createElement("div");
     container.className = "bookmark-group";
     return container;
 };
 
 const createGroupTitle = (title) => {
     const h2 = document.createElement("h2");
     h2.innerHTML = title;
     return h2;
 };
 
 const createBookmark = ({ label, url }) => {
     const li = document.createElement("li");
     const a = document.createElement("a");
     a.href = url;
     a.innerHTML = label;
     li.append(a);
     return li;
 };
 
 const createBookmarkList = (bookmarks) => {
     const ul = document.createElement("ul");
     bookmarks.map(createBookmark).forEach((li) => ul.append(li));
     return ul;
 };
 
 const createGroup = ({ label, bookmarks }) => {
     const container = createGroupContainer();
     const title = createGroupTitle(label);
     const bookmarkList = createBookmarkList(bookmarks);
     container.append(title);
     container.append(bookmarkList);
     return container;
 };
 
 const injectBookmarks = () => {
     const bookmarksContainer = document.getElementById("bookmarks");
     bookmarksContainer.append();
     bookmarks.map(createGroup).forEach((group) => bookmarksContainer.append(group));
 };
 
 injectBookmarks();
 
