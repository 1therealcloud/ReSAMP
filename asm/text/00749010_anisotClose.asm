.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c92474:byte
public _anisotClose
.text segment byte public use32 'CODE'
_anisotClose:
mov eax, dword ptr ds:[unk_c92474]
dec eax
mov dword ptr ds:[unk_c92474], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
