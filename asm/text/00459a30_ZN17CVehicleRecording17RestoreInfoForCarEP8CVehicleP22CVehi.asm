.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording20RestoreInfoForMatrixER7CMatrixP22CVehicleStateEachFrame:near
extern g_blendDistInv_:byte
extern unk_858c58:byte
extern unk_858eac:byte
public _ZN17CVehicleRecording17RestoreInfoForCarEP8CVehicleP22CVehicleStateEachFrameb
public loc_459aed
public loc_459aef
public loc_459b16
public loc_459b26
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording17RestoreInfoForCarEP8CVehicleP22CVehicleStateEachFrameb:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
push edi
mov edi, dword ptr [esp + 010h]
push edi
push eax
call near ptr _ZN17CVehicleRecording20RestoreInfoForMatrixER7CMatrixP22CVehicleStateEachFrame
movsx ecx, word ptr [edi + 4]
mov dword ptr [esp + 018h], ecx
add esp, 8
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858eac]
fstp dword ptr [esi + 044h]
movsx edx, word ptr [edi + 6]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858eac]
fstp dword ptr [esi + 048h]
movsx eax, word ptr [edi + 8]
mov dword ptr [esp + 010h], eax
xor eax, eax
mov dword ptr [esi + 050h], eax
fild dword ptr [esp + 010h]
mov dword ptr [esi + 054h], eax
mov dword ptr [esi + 058h], eax
fmul dword ptr ds:[unk_858eac]
fstp dword ptr [esi + 04Ch]
movsx ecx, byte ptr [edi + 010h]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esi + 0494h]
movsx edx, byte ptr [edi + 011h]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esi + 049Ch]
movsx ecx, byte ptr [edi + 012h]
mov dword ptr [esp + 010h], ecx
mov cl, 0DFh
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esi + 04A0h]
mov dl, byte ptr [edi + 013h]
db 03Ah,0D0h ; cmp dl, al
mov dl, byte ptr [esi + 0428h]
je short loc_459aed
or dl, 020h
jmp short loc_459aef
loc_459aed:
and dl, cl
loc_459aef:
mov byte ptr [esi + 0428h], dl
cmp byte ptr [esp + 014h], al
je short loc_459b16
mov dword ptr [esi + 049Ch], eax
mov dword ptr [esi + 04A0h], eax
mov dword ptr [esi + 044h], eax
mov dword ptr [esi + 048h], eax
mov dword ptr [esi + 04Ch], eax
and byte ptr [esi + 0428h], cl
loc_459b16:
cmp dword ptr [esi + 0590h], 9
jne short loc_459b26
and byte ptr [esi + 0614h], 0E7h
loc_459b26:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
