.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern _ZN11CTheScripts17ScriptSphereArrayE:byte
extern _ZN11CTheScripts21ScriptCheckpointArrayE:byte
extern _ZN11CTheScripts23ScriptEffectSystemArrayE:byte
extern _ZN11CTheScripts23ScriptSequenceTaskArrayE:byte
extern gFireManager:byte
extern g_pedGroups:byte
extern unk_a43f6a:byte
extern unk_a44072:byte
extern unk_a44112:byte
extern unk_a9126a:byte
extern unk_a94d68:byte
extern unk_a94d6c:byte
extern unk_b71f82:byte
extern unk_c098e0:byte
extern unk_c0aff4:byte
extern unk_c0b01c:byte
extern unk_c3a120:byte
extern unk_c3a1a0:byte
public _ZN11CTheScripts25GetActualScriptThingIndexEih
public loc_4839ae
public loc_4839cf
public loc_4839f7
public loc_483a1b
public loc_483a42
public loc_483a66
public loc_483a86
public loc_483aa5
public loc_483ac0
public loc_483ae5
public loc_483b00
public loc_483b08
.text segment byte public use32 'CODE'
_ZN11CTheScripts25GetActualScriptThingIndexEih:
push edi
mov edi, dword ptr [esp + 8]
cmp edi, -1
jne short loc_4839ae
or eax, edi
pop edi
ret
loc_4839ae:
movzx eax, byte ptr [esp + 0Ch]
push esi
mov esi, edi
and esi, 0FFFFh
shr edi, 010h
cmp eax, 8
db 0Fh,087h,038h,01h,00h,00h ; ja 0x483b00
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x483b08]
dd offset loc_483b08
loc_4839cf:
lea eax, [esi + esi*2]
shl eax, 3
movzx ecx, word ptr [eax + unk_a9126a]
cmp edi, ecx
jne near ptr loc_483b00
mov cl, byte ptr [eax + _ZN11CTheScripts17ScriptSphereArrayE]
test cl, cl
je near ptr loc_483b00
mov eax, esi
pop esi
pop edi
ret
loc_4839f7:
movzx edx, word ptr [esi*8 + unk_a44112]
cmp edi, edx
jne near ptr loc_483b00
mov al, byte ptr [esi*8 + _ZN11CTheScripts23ScriptEffectSystemArrayE]
test al, al
je near ptr loc_483b00
mov eax, esi
pop esi
pop edi
ret
loc_483a1b:
mov eax, esi
imul eax, eax, 07Ch
movzx ecx, word ptr [eax + unk_a94d6c]
cmp edi, ecx
jne near ptr loc_483b00
mov cl, byte ptr [eax + unk_a94d68]
test cl, cl
je near ptr loc_483b00
mov eax, esi
pop esi
pop edi
ret
loc_483a42:
movzx edx, word ptr [esi*8 + unk_a44072]
cmp edi, edx
jne near ptr loc_483b00
mov al, byte ptr [esi*8 + _ZN11CTheScripts21ScriptCheckpointArrayE]
test al, al
je near ptr loc_483b00
mov eax, esi
pop esi
pop edi
ret
loc_483a66:
movzx eax, word ptr [esi*4 + unk_a43f6a]
cmp edi, eax
jne near ptr loc_483b00
mov al, byte ptr [esi*4 + _ZN11CTheScripts23ScriptSequenceTaskArrayE]
test al, al
je short loc_483b00
mov eax, esi
pop esi
pop edi
ret
loc_483a86:
lea eax, [esi + esi*4]
shl eax, 3
movzx ecx, word ptr [eax + unk_b71f82]
cmp edi, ecx
jne short loc_483b00
test byte ptr [eax + gFireManager], 2
je short loc_483b00
mov eax, esi
pop esi
pop edi
ret
loc_483aa5:
movzx edx, word ptr [esi*2 + unk_c3a120]
cmp edi, edx
jne short loc_483b00
mov al, byte ptr [esi + unk_c3a1a0]
test al, al
je short loc_483b00
mov eax, esi
pop esi
pop edi
ret
loc_483ac0:
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
movzx eax, word ptr [esi*2 + unk_c0aff4]
cmp edi, eax
jne short loc_483b00
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov al, byte ptr [esi + unk_c0b01c]
test al, al
je short loc_483b00
mov eax, esi
pop esi
pop edi
ret
loc_483ae5:
movzx ecx, word ptr [esi*2 + g_pedGroups]
cmp edi, ecx
jne short loc_483b00
mov al, byte ptr [esi + unk_c098e0]
test al, al
je short loc_483b00
mov eax, esi
pop esi
pop edi
ret
loc_483b00:
pop esi
or eax, 0FFFFFFFFh
pop edi
ret
mov edi, edi
loc_483b08:
dd offset loc_4839cf
dd offset loc_4839f7
dd offset loc_483a1b
dd offset loc_483a42
dd offset loc_483a66
dd offset loc_483a86
dd offset loc_483aa5
dd offset loc_483ac0
dd offset loc_483ae5
nop
nop
nop
nop
.text ends
end
