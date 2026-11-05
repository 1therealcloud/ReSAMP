.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10FxSystem_c4StopEv
public loc_4aa3b0
public loc_4aa3c7
.text segment byte public use32 'CODE'
_ZN10FxSystem_c4StopEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
mov byte ptr [esi + 050h], 1
mov dword ptr [esi + 054h], 0
mov cl, byte ptr [eax + 01Bh]
push edi
xor edi, edi
test cl, cl
jle short loc_4aa3c7
jmp short loc_4aa3b0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4aa3b0:
mov ecx, dword ptr [esi + 078h]
mov ecx, dword ptr [ecx + edi*4]
mov edx, dword ptr [ecx]
call dword ptr [edx + 0Ch]
mov eax, dword ptr [esi + 8]
movsx ecx, byte ptr [eax + 01Bh]
inc edi
cmp edi, ecx
jl short loc_4aa3b0
loc_4aa3c7:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
