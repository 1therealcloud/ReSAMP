.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CLoadingScreen14m_PopUpMessageE:byte
public _ZN14CLoadingScreen14DisplayMessageEPKc
public loc_590230
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen14DisplayMessageEPKc:
mov eax, dword ptr [esp + 4]
mov edx, offset _ZN14CLoadingScreen14m_PopUpMessageE
sub edx, eax
jmp short loc_590230
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_590230:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_590230
ret
db 090h,090h,090h,090h,090h
.text ends
end
