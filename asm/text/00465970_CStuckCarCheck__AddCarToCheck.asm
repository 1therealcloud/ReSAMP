.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CStuckCarCheck__AddCarToCheck
public loc_4659a3
public loc_4659bb
public loc_4659d8
public loc_4659db
public loc_465a2c
.text segment byte public use32 'CODE'
CStuckCarCheck__AddCarToCheck:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [esi + 4]
mov eax, ebx
sar eax, 8
cmp byte ptr [edx + eax*1], bl
jne near ptr loc_465a2c
mov edx, dword ptr [esi]
imul eax, eax, 0A18h
add eax, edx
mov esi, eax
test esi, esi
je near ptr loc_465a2c
xor eax, eax
loc_4659a3:
movzx edx, ax
lea edx, [edx + edx*8]
cmp dword ptr [ecx + edx*4], 0
jl short loc_4659bb
inc eax
cmp ax, 010h
jb short loc_4659a3
pop esi
pop ebx
ret 020h
loc_4659bb:
cmp ax, 010h
jae short loc_465a2c
movzx eax, ax
lea eax, [eax + eax*8]
lea eax, [ecx + eax*4]
mov dword ptr [eax], ebx
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_4659d8
add ecx, 030h
jmp short loc_4659db
loc_4659d8:
lea ecx, [esi + 4]
loc_4659db:
mov esi, dword ptr [ecx]
lea edx, [eax + 4]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 014h], ecx
mov cl, byte ptr [esp + 018h]
mov dword ptr [eax + 018h], edx
mov dl, byte ptr [esp + 01Ch]
mov byte ptr [eax + 01Dh], cl
mov cl, byte ptr [esp + 020h]
mov byte ptr [eax + 01Eh], dl
mov dl, byte ptr [esp + 024h]
mov byte ptr [eax + 01Fh], cl
mov cl, byte ptr [esp + 028h]
mov byte ptr [eax + 01Ch], 0
mov byte ptr [eax + 020h], dl
mov byte ptr [eax + 021h], cl
loc_465a2c:
pop esi
pop ebx
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
