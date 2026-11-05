.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public _sub_600730
public loc_600752
public loc_600773
public loc_600785
public loc_600797
.text segment byte public use32 'CODE'
_sub_600730:
mov eax, dword ptr [esp + 0Ch]
fld dword ptr ds:[fZero]
xor edx, edx
test eax, eax
push esi
mov dword ptr [ecx + 030h], eax
jle short loc_600773
mov esi, dword ptr [esp + 8]
push ebx
push edi
mov edi, dword ptr [esp + 014h]
mov eax, ecx
sub esi, ecx
loc_600752:
mov ebx, dword ptr [esi + eax*1]
mov dword ptr [eax], ebx
movzx ebx, byte ptr [edx + edi*1]
mov dword ptr [esp + 018h], ebx
inc edx
add eax, 4
fiadd dword ptr [esp + 018h]
fst dword ptr [eax + 014h]
mov ebx, dword ptr [ecx + 030h]
cmp edx, ebx
jl short loc_600752
pop edi
pop ebx
loc_600773:
mov eax, dword ptr [ecx + 030h]
xor edx, edx
test eax, eax
jle short loc_600797
fdivr dword ptr ds:[fOne]
lea eax, [ecx + 018h]
loc_600785:
fld st(0)
inc edx
fmul dword ptr [eax]
add eax, 4
fstp dword ptr [eax - 4]
mov esi, dword ptr [ecx + 030h]
cmp edx, esi
jl short loc_600785
loc_600797:
fstp st(0)
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
