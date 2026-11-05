.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCheckpoints__PlaceMarker:near
extern _ZN11CTheScripts21ScriptCheckpointArrayE:byte
extern _ZN11CTheScripts25NumberOfScriptCheckpointsE:byte
extern __addScriptObject:near
extern unk_a44074:byte
extern unk_a44078:byte
public _ZN11CTheScripts19AddScriptCheckpointEfffffffi
public loc_4935b3
public loc_4935c4
public loc_493638
public loc_49363f
public loc_493644
public loc_493651
public loc_4936a0
public loc_4936a8
.text segment byte public use32 'CODE'
_ZN11CTheScripts19AddScriptCheckpointEfffffffi:
mov al, byte ptr ds:[_ZN11CTheScripts21ScriptCheckpointArrayE]
sub esp, 024h
push ebx
push esi
xor ebx, ebx
xor esi, esi
db 03Ah,0C3h ; cmp al, bl
push edi
je short loc_4935c4
loc_4935b3:
cmp esi, 014h
jae short loc_4935c4
mov al, byte ptr [esi*8 + unk_a44078]
inc esi
db 03Ah,0C3h ; cmp al, bl
jne short loc_4935b3
loc_4935c4:
push 3
push esi
mov byte ptr [esi*8 + _ZN11CTheScripts21ScriptCheckpointArrayE], 1
call near ptr __addScriptObject
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 044h]
mov edi, eax
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [esp + 050h]
add esp, 8
cmp eax, 8
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
db 077h,027h ; ja 0x493651
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x4936a8]
dd offset loc_4936a8
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4936a0]
dd offset loc_4936a0
loc_493638:
mov byte ptr [esp + 034h], 020h
jmp short loc_493644
loc_49363f:
mov byte ptr [esp + 034h], 060h
loc_493644:
mov byte ptr [esp + 040h], 0FFh
mov byte ptr [esp + 03Ch], bl
mov byte ptr [esp + 038h], bl
loc_493651:
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
push ebx
push 03D99999Ah
push 0400h
push edx
mov edx, dword ptr [esp + 04Ch]
push ecx
mov ecx, dword ptr [esp + 054h]
push edx
mov edx, dword ptr [esp + 064h]
push ecx
push edx
lea ecx, [esp + 038h]
push ecx
lea edx, [esp + 048h]
push edx
push eax
push edi
call near ptr CCheckpoints__PlaceMarker
add esp, 030h
inc word ptr ds:[_ZN11CTheScripts25NumberOfScriptCheckpointsE]
mov dword ptr [esi*8 + unk_a44074], eax
mov eax, edi
pop edi
pop esi
pop ebx
add esp, 024h
ret
loc_4936a0:
dd offset loc_493638
dd offset loc_49363f
loc_4936a8:
db 00h,00h,00h,01h,01h,01h,01h,01h,01h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
