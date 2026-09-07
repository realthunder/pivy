%typemap(in) (const void * bufpointer, size_t bufsize) {

  if (PyUnicode_Check($input))
  {
    $1 = (void *) PyUnicode_AsUTF8($input);
    $2 = PyUnicode_GET_LENGTH($input);
  }
  else if (PyBytes_Check($input))
  { 
    $1 = (void *) PyBytes_AsString($input);
    $2 = PyBytes_Size($input);
  }
  else
  {
    PyErr_SetString(PyExc_ValueError, "Expecting a string");
    return NULL;
  }
}
