within BuildSysPro.BoundaryConditions.Scenarios.DrawOffScenario;
impure function readCSVmatrix "Read matrix from a CSV text file with semicolon delimiter"
  input String fileName "Name of the file that shall be read";
  input Integer nColumns = 3 "Number of columns to read";
  output Real matrix[Modelica.Utilities.Streams.countLines(fileName), nColumns] "Parsed matrix";

protected
  Integer nLines = Modelica.Utilities.Streams.countLines(fileName);
  String line;
  Boolean eof;
  Integer i_start;
  Integer i_sep;
  Integer len;
  String s;

algorithm
  for i in 1:nLines loop
    (line, eof) := Modelica.Utilities.Streams.readLine(fileName, i);
    len := Modelica.Utilities.Strings.length(line);
    i_start := 1;
    for col in 1:nColumns loop
      i_sep := i_start;
      while i_sep <= len and Modelica.Utilities.Strings.substring(line, i_sep, i_sep) <> ";" loop
        i_sep := i_sep + 1;
      end while;
      s := Modelica.Utilities.Strings.substring(line, i_start, i_sep - 1);
      // Replace comma with dot if comma decimal separator is used
      for k in 1:Modelica.Utilities.Strings.length(s) loop
        if Modelica.Utilities.Strings.substring(s, k, k) == "," then
          s := Modelica.Utilities.Strings.substring(s, 1, k - 1) + "." + Modelica.Utilities.Strings.substring(s, k + 1, Modelica.Utilities.Strings.length(s));
          break;
        end if;
      end for;
      (matrix[i, col], ) := Modelica.Utilities.Strings.scanReal(s, 1);
      i_start := i_sep + 1;
    end for;
  end for;
end readCSVmatrix;
