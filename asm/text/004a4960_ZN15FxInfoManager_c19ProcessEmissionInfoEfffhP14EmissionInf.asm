.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
public _ZN15FxInfoManager_c19ProcessEmissionInfoEfffhP14EmissionInfo_t
public loc_4a49d6
public loc_4a49fd
public loc_4a4a06
.text segment byte public use32 'CODE'
_ZN15FxInfoManager_c19ProcessEmissionInfoEfffhP14EmissionInfo_t:
fld dword ptr [esp + 8]
push ebx
fmul dword ptr ds:[unk_85862c]
xor ebx, ebx
push ebp
push esi
mov esi, dword ptr [esp + 020h]
mov eax, 03F800000h
fstp dword ptr [esi]
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 03Ch], eax
mov eax, 040000000h
push edi
mov edi, ecx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], ebx
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 034h], ebx
mov dword ptr [esi + 038h], ebx
mov dword ptr [esi + 040h], ebx
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 048h], ebx
mov dword ptr [esi + 04Ch], ebx
mov dword ptr [esi + 050h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 058h], ebx
mov dword ptr [esi + 05Ch], eax
mov dword ptr [esi + 060h], ebx
mov dword ptr [esi + 064h], eax
mov al, byte ptr [edi + 8]
xor ebp, ebp
db 03Ah,0C3h ; cmp al, bl
jle short loc_4a4a06
loc_4a49d6:
mov eax, dword ptr [edi + 4]
mov ecx, dword ptr [eax + ebp*4]
test byte ptr [ecx + 5], 010h
je short loc_4a49fd
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [ecx]
push esi
push eax
mov eax, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 024h]
push ebx
push eax
call dword ptr [edx + 8]
loc_4a49fd:
movsx ecx, byte ptr [edi + 8]
inc ebp
cmp ebp, ecx
jl short loc_4a49d6
loc_4a4a06:
pop edi
pop esi
pop ebp
pop ebx
ret 014h
db 090h,090h,090h
.text ends
end
