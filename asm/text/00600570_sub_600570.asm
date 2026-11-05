.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public sub_600570
public loc_600590
.text segment byte public use32 'CODE'
sub_600570:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
lea eax, [ecx + 031h]
xor ebx, ebx
mov dword ptr [esp + 010h], eax
lea esi, [ecx + 019h]
add edi, 8
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_600590:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ecx + ebx*4]
mov dword ptr [esi - 019h], edx
fld dword ptr [edi - 8]
call near ptr __ftol2
mov byte ptr [esi - 1], al
fld dword ptr [edi - 4]
call near ptr __ftol2
mov byte ptr [esi], al
fld dword ptr [edi]
call near ptr __ftol2
mov byte ptr [esi + 1], al
fld dword ptr [edi + 4]
call near ptr __ftol2
mov byte ptr [esi + 2], al
cmp dword ptr [ebp], 0
mov eax, dword ptr [esp + 010h]
setne cl
mov byte ptr [eax - 1], cl
mov edx, dword ptr [ebp + 4]
test edx, edx
setne dl
mov byte ptr [eax], dl
inc ebx
add eax, 2
add edi, 010h
add esi, 4
add ebp, 8
cmp ebx, 6
mov dword ptr [esp + 010h], eax
jl short loc_600590
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
