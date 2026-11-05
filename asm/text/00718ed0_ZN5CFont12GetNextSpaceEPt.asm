.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CFont12GetNextSpaceEPt
public loc_718ee0
public loc_718ef2
.text segment byte public use32 'CODE'
_ZN5CFont12GetNextSpaceEPt:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax]
cmp cl, 020h
je short loc_718ef2
jmp short loc_718ee0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_718ee0:
test cl, cl
je short loc_718ef2
cmp cl, 07Eh
je short loc_718ef2
mov cl, byte ptr [eax + 1]
inc eax
cmp cl, 020h
jne short loc_718ee0
loc_718ef2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
