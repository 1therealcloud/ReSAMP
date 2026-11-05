.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN7CReplay19m_PedPoolConversionE:byte
extern _ZN7CReplay24IsThisPedUsedInRecordingEi:near
public _ZN7CReplay32InitialisePedPoolConversionTableEv
public loc_45ef40
public loc_45ef54
public loc_45ef61
public loc_45ef77
public loc_45ef87
public loc_45ef96
.text segment byte public use32 'CODE'
_ZN7CReplay32InitialisePedPoolConversionTableEv:
push ecx
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push esi
push edi
or eax, 0FFFFFFFFh
mov ecx, 08Ch
mov edi, offset _ZN7CReplay19m_PedPoolConversionE
rep stosd
xor esi, esi
xor edi, edi
xor ebx, ebx
loc_45ef40:
mov eax, dword ptr [ebp + 4]
cmp byte ptr [eax + edi*1], 0
js short loc_45ef54
mov ecx, dword ptr [ebp]
add ecx, ebx
mov dword ptr [esp + 010h], ecx
jne short loc_45ef87
loc_45ef54:
push esi
call near ptr _ZN7CReplay24IsThisPedUsedInRecordingEi
add esp, 4
test al, al
jne short loc_45ef77
loc_45ef61:
inc esi
cmp esi, 08Ch
jge short loc_45ef96
push esi
call near ptr _ZN7CReplay24IsThisPedUsedInRecordingEi
add esp, 4
test al, al
je short loc_45ef61
loc_45ef77:
mov dword ptr [esi*4 + _ZN7CReplay19m_PedPoolConversionE], edi
inc esi
cmp esi, 08Ch
jge short loc_45ef96
loc_45ef87:
add ebx, 07C4h
inc edi
cmp ebx, 043F30h
jl short loc_45ef40
loc_45ef96:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
