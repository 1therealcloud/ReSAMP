.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts21ScriptCheckpointArrayE:byte
extern _ZN11CTheScripts25GetActualScriptThingIndexEih:near
extern _ZN11CTheScripts25NumberOfScriptCheckpointsE:byte
extern sub_722fc0:near
extern unk_a44074:byte
public sub_4936c0
public loc_4936fc
public loc_49370a
.text segment byte public use32 'CODE'
sub_4936c0:
mov eax, dword ptr [esp + 4]
push 3
push eax
call near ptr _ZN11CTheScripts25GetActualScriptThingIndexEih
add esp, 8
cmp eax, -1
je short loc_49370a
push esi
lea esi, [eax*8 + unk_a44074]
mov byte ptr [eax*8 + _ZN11CTheScripts21ScriptCheckpointArrayE], 0
mov eax, dword ptr [esi]
test eax, eax
je short loc_4936fc
mov edx, dword ptr [eax + 4]
xor ecx, ecx
mov cx, word ptr [eax]
push ecx
push edx
call near ptr sub_722fc0
add esp, 8
loc_4936fc:
dec word ptr ds:[_ZN11CTheScripts25NumberOfScriptCheckpointsE]
mov dword ptr [esi], 0
pop esi
loc_49370a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
