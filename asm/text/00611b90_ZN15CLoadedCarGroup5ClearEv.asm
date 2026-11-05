.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CLoadedCarGroup5ClearEv
.text segment byte public use32 'CODE'
_ZN15CLoadedCarGroup5ClearEv:
push edi
mov edi, ecx
mov ecx, 0Bh
or eax, 0FFFFFFFFh
rep stosd
stosw
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
