.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK20CTaskComplexCarDrive8SetUpCarEv
.text segment byte public use32 'CODE'
_ZNK20CTaskComplexCarDrive8SetUpCarEv:
mov eax, dword ptr [ecx + 0Ch]
mov dl, byte ptr [eax + 03B9h]
mov byte ptr [ecx + 01Dh], dl
mov dl, byte ptr [eax + 03BAh]
mov byte ptr [ecx + 01Eh], dl
mov al, byte ptr [eax + 03D0h]
mov byte ptr [ecx + 01Fh], al
mov byte ptr [ecx + 020h], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
