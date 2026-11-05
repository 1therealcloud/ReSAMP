.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts24ScriptConnectLodsObjectsE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern unk_a44804:byte
public sub_470980
public loc_4709dc
public loc_4709f0
public loc_4709f9
public loc_470a16
.text segment byte public use32 'CODE'
sub_470980:
push ecx
mov ecx, dword ptr [esp + 8]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov esi, dword ptr [edi]
mov edi, dword ptr [edi + 4]
sub ecx, esi
mov eax, 013E22CBDh
imul ecx
mov ecx, dword ptr [esp + 01Ch]
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx ebx, byte ptr [edx + edi*1]
shl edx, 8
add ebx, edx
sub ecx, esi
mov eax, 013E22CBDh
imul ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
movzx eax, byte ptr [edx + edi*1]
shl edx, 8
xor ebp, ebp
mov dword ptr [esp + 010h], 0FFFFFFFFh
add eax, edx
lea ebx, [ebx]
loc_4709dc:
mov ecx, dword ptr [ebp*8 + _ZN11CTheScripts24ScriptConnectLodsObjectsE]
cmp ecx, ebx
jne short loc_4709f0
cmp dword ptr [ebp*8 + unk_a44804], eax
je short loc_470a16
loc_4709f0:
cmp ecx, -1
jne short loc_4709f9
mov dword ptr [esp + 010h], ebp
loc_4709f9:
inc ebp
cmp ebp, 0Ah
jl short loc_4709dc
mov ecx, dword ptr [esp + 010h]
cmp ecx, -1
je short loc_470a16
mov dword ptr [ecx*8 + _ZN11CTheScripts24ScriptConnectLodsObjectsE], ebx
mov dword ptr [ecx*8 + unk_a44804], eax
loc_470a16:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 0FFh,0EBh,0C8h,045h
.text ends
end
