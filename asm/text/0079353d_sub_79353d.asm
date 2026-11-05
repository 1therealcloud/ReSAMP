.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_79353d
public loc_793556
public loc_793562
.text segment byte public use32 'CODE'
sub_79353d:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 0Ch]
imul ecx, eax
push edi
mov edi, dword ptr [ebp + 8]
add edi, ecx
dec eax
js short loc_793562
push esi
lea esi, [eax + 1]
loc_793556:
sub edi, dword ptr [ebp + 0Ch]
mov ecx, edi
call dword ptr [ebp + 014h]
dec esi
jne short loc_793556
pop esi
loc_793562:
pop edi
pop ebp
ret 010h
.text ends
end
