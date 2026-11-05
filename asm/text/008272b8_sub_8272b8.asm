.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?_CallCatchBlock2@@YAPAXPAUEHRegistrationNode@@PBU_s_FuncInfo@@PAXHK@Z:near
extern __SEH_epilog:near
extern __getptd:near
extern __try:near
extern sub_8216ff:near
extern sub_826f9a:near
extern sub_8273fb:near
extern unk_888328:byte
public sub_8272b8
public loc_827375
public loc_82737c
public loc_82739d
public loc_8273c9
public loc_8273e0
.text segment byte public use32 'CODE'
sub_8272b8:
push 040h
push offset unk_888328
call near ptr __try
mov ebx, ecx
mov edi, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 01Ch], ebx
and dword ptr [ebp - 020h], 0
mov eax, dword ptr [edi - 4]
mov dword ptr [ebp - 024h], eax
push dword ptr [esi + 018h]
lea eax, [ebp - 02Ch]
push eax
call near ptr sub_8216ff
pop ecx
pop ecx
mov dword ptr [ebp - 030h], eax
call near ptr __getptd
mov eax, dword ptr [eax + 078h]
mov dword ptr [ebp - 034h], eax
call near ptr __getptd
mov eax, dword ptr [eax + 07Ch]
mov dword ptr [ebp - 038h], eax
call near ptr __getptd
mov dword ptr [eax + 078h], esi
call near ptr __getptd
mov ecx, dword ptr [ebp + 010h]
mov dword ptr [eax + 07Ch], ecx
and dword ptr [ebp - 4], 0
mov dword ptr [ebp - 4], 1
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push ebx
push dword ptr [ebp + 014h]
push edi
call near ptr ?_CallCatchBlock2@@YAPAXPAUEHRegistrationNode@@PBU_s_FuncInfo@@PAXHK@Z
add esp, 014h
mov dword ptr [ebp - 01Ch], eax
and dword ptr [ebp - 4], 0
jmp near ptr loc_8273e0
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax]
mov dword ptr [ebp - 03Ch], eax
mov eax, dword ptr [ebp - 03Ch]
cmp dword ptr [eax], 0E06D7363h
jne short loc_827375
mov eax, dword ptr [ebp - 03Ch]
cmp dword ptr [eax + 010h], 3
jne short loc_827375
mov eax, dword ptr [ebp - 03Ch]
cmp dword ptr [eax + 014h], 019930520h
jne short loc_827375
mov eax, dword ptr [ebp - 03Ch]
cmp dword ptr [eax + 01Ch], 0
mov dword ptr [ebp - 040h], 1
je short loc_82737c
loc_827375:
mov dword ptr [ebp - 040h], 0
loc_82737c:
mov eax, dword ptr [ebp - 040h]
ret
mov esp, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp + 014h]
mov eax, dword ptr [ecx + 8]
mov dword ptr [ebp - 044h], eax
mov edi, dword ptr [ebp + 0Ch]
mov eax, dword ptr [edi + 8]
mov dword ptr [ebp - 048h], eax
mov edx, dword ptr [ecx + 010h]
mov dword ptr [ebp - 04Ch], edx
xor edx, edx
loc_82739d:
mov dword ptr [ebp - 050h], edx
cmp edx, dword ptr [ecx + 0Ch]
jae short loc_8273c9
lea esi, [edx + edx*4]
mov ebx, dword ptr [ebp - 04Ch]
lea esi, [ebx + esi*4]
mov ebx, dword ptr [esi + 4]
cmp eax, ebx
db 07Eh,03Dh ; jle 0x8273f2
cmp eax, dword ptr [esi + 8]
db 07Fh,038h ; jg 0x8273f2
lea eax, [ebx + 1]
mov dword ptr [ebp - 048h], eax
mov edx, dword ptr [ebp - 044h]
mov eax, dword ptr [edx + eax*8]
mov dword ptr [ebp - 048h], eax
loc_8273c9:
push eax
push ecx
xor esi, esi
push esi
push edi
call near ptr sub_826f9a
add esp, 010h
mov dword ptr [ebp - 01Ch], esi
mov dword ptr [ebp - 4], esi
mov esi, dword ptr [ebp + 8]
loc_8273e0:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_8273fb
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
