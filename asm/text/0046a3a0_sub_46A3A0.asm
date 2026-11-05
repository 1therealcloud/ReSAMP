.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_46A3A0
public loc_46a3b0
public loc_46a3c4
.text segment byte public use32 'CODE'
_sub_46A3A0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov eax, edi
sub esi, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_46a3b0:
mov dl, byte ptr [eax]
mov byte ptr [esi + eax*1], dl
inc eax
test dl, dl
jne short loc_46a3b0
lea eax, [edi + 018h]
lea edx, [ecx + 018h]
pop edi
sub edx, eax
pop esi
loc_46a3c4:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_46a3c4
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
