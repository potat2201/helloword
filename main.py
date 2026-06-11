import tkinter as tk


def main() -> None:
    root = tk.Tk()
    root.title("Hello World")
    root.geometry("320x160")
    root.resizable(False, False)

    label = tk.Label(root, text="Hey this is Hello World", font=("Helvetica", 24))
    label.pack(expand=True)

    root.mainloop()


if __name__ == "__main__":
    main()
