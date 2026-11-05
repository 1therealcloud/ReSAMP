.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock10CurrentDayE:byte
extern _ZN6CClock12SetGameClockEhhh:near
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN8CPickups8PassTimeEj:near
public _ZN10CGameLogic8PassTimeEj
public loc_4414f6
public loc_441510
public loc_44151b
public loc_441531
.text segment byte public use32 'CODE'
_ZN10CGameLogic8PassTimeEj:
mov ecx, dword ptr [esp + 4]
push ebp
movzx ebp, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
push esi
movzx esi, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
add esi, ecx
cmp esi, 03Ch
push edi
movzx edi, byte ptr ds:[_ZN6CClock10CurrentDayE]
jl short loc_4414f6
mov eax, 088888889h
mul esi
shr edx, 5
mov eax, edx
imul eax, eax, -03Ch
add esi, eax
add ebp, edx
loc_4414f6:
cmp ebp, 018h
jl short loc_441531
mov eax, 0AAAAAAABh
mul ebp
push ebx
mov ebx, edx
shr ebx, 4
mov ecx, ebx
imul ecx, ecx, -018h
add ebp, ecx
nop
loc_441510:
inc edi
cmp edi, 7
jle short loc_44151b
mov edi, 1
loc_44151b:
push 03F800000h
push 086h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
dec ebx
jne short loc_441510
pop ebx
loc_441531:
push edi
push esi
push ebp
call near ptr _ZN6CClock12SetGameClockEhhh
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
imul eax, eax, 03E8h
pop edi
pop esi
pop ebp
mov dword ptr [esp + 4], eax
jmp near ptr _ZN8CPickups8PassTimeEj
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
