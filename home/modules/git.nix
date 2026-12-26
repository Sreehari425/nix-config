{ ... }: {
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Sreehari Anil";
        email = "sreehari7102008@gmail.com";
      };
      init.defaultBranch = "main";
      gpg = {
        format = "ssh";
        "ssh".program = "ssh-keygen";
      };
      commit.gpgSign = true;
      filter."lfs" = {
        clean = "git-lfs clean -- %f";
        smudge = "git-lfs smudge -- %f";
        process = "git-lfs filter-process";
        required = true;
      };
      credential.helper = "/usr/lib/git-core/git-credential-libsecret";

      sendemail = {
        identity = "gmail";
        smtpencryption = "tls";

        gmail = {
          from = "Sreehari Anil <sreehari7102008@gmail.com>";
          smtpserver = "smtp.gmail.com";
          smtpuser = "sreehari7102008@gmail.com";
          smtpserverport = 587;
        };

        personal = {
          from = "Sreehari Anil <sreehari@sreeharianil.me>";
          smtpserver = "smtp.zoho.in";
          smtpuser = "sreehari@sreeharianil.me";
          smtpserverport = 587;
        };

        saeos = {
          from = "Sreehari Anil <sreeharianil@saeos.dev>";
          smtpserver = "smtp.zoho.in";
          smtpuser = "sreeharianil@saeos.dev";
          smtpserverport = 587;
        };
      };

    };
    signing = {
      key = "/home/sreehari/.ssh/id_rsa.pub";
      signByDefault = true;
    };
  };
}
