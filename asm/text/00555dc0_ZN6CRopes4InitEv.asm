.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _controlledCraneNumber:byte
extern unk_b76bdd:byte
extern unk_b7851d:byte
public _ZN6CRopes4InitEv
public loc_555dd0
.text segment byte public use32 'CODE'
_ZN6CRopes4InitEv:
mov eax, offset unk_b76bdd
jmp short loc_555dd0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_555dd0:
mov byte ptr [eax], 0
add eax, 0328h
cmp eax, offset unk_b7851d
jl short loc_555dd0
mov dword ptr ds:[_controlledCraneNumber], 0
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
