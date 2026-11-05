.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public _sub_604220
public loc_604260
public loc_604291
public loc_6042a3
.text segment byte public use32 'CODE'
_sub_604220:
sub esp, 024h
fld dword ptr ds:[fZero]
xor eax, eax
mov edx, ecx
mov dword ptr [esp + 4], eax
push esi
push edi
mov word ptr [esp + 010h], ax
mov eax, 0C8h
mov ecx, 6
lea edi, [esp + 014h]
rep stosd
lea esi, [esp + 014h]
xor ecx, ecx
mov byte ptr [esp + 0Ch], 1
mov dword ptr [edx + 030h], 6
mov eax, edx
sub esi, edx
mov edi, edi
loc_604260:
mov edi, dword ptr [esi + eax*1]
mov dword ptr [eax], edi
movzx edi, byte ptr [esp + ecx*1 + 0Ch]
mov dword ptr [esp + 8], edi
inc ecx
add eax, 4
fiadd dword ptr [esp + 8]
fst dword ptr [eax + 014h]
mov edi, dword ptr [edx + 030h]
cmp ecx, edi
jl short loc_604260
mov eax, edi
xor ecx, ecx
test eax, eax
jle short loc_6042a3
fdivr dword ptr ds:[fOne]
lea eax, [edx + 018h]
loc_604291:
fld st(0)
inc ecx
fmul dword ptr [eax]
add eax, 4
fstp dword ptr [eax - 4]
mov esi, dword ptr [edx + 030h]
cmp ecx, esi
jl short loc_604291
loc_6042a3:
pop edi
fstp st(0)
pop esi
add esp, 024h
ret
db 090h,090h,090h,090h,090h
.text ends
end
