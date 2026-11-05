.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts15StreamedScriptsE:byte
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
extern _ZN16CStreamedScripts37GetStreamedScriptWithThisStartAddressEPh:near
extern _ZN22CTaskSimpleFinishBrainC2Ev:near
extern _ZN23CScriptedBrainTaskStore7SetTaskEP4CPedP5CTask:near
extern _ZN5CTasknwEj:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _eh_handler_465aa0:near
extern unk_a47b64:byte
public _ZN14CRunningScript18ShutdownThisScriptEv
public loc_465ae8
public loc_465aff
public loc_465b11
public loc_465b78
public loc_465b7a
public loc_465b9d
public loc_465baf
public def_465AF8
public jpt_465AF8
.text segment byte public use32 'CODE'
_ZN14CRunningScript18ShutdownThisScriptEv:
push -1
push offset _eh_handler_465aa0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 0C7h]
test al, al
push edi
mov byte ptr [esi + 0C4h], 0
je short loc_465ae8
mov eax, dword ptr [esi + 010h]
push eax
mov ecx, offset _ZN11CTheScripts15StreamedScriptsE
call near ptr _ZN16CStreamedScripts37GetStreamedScriptWithThisStartAddressEPh
shl eax, 5
lea ecx, [eax + unk_a47b64]
mov al, byte ptr [ecx]
dec al
mov byte ptr [ecx], al
loc_465ae8:
movsx eax, byte ptr [esi + 0C9h]
cmp eax, 5
db 0Fh,087h,0F2h,00h,00h,00h ; ja 0x465bea
db 0FFh,024h,085h,0FCh,05Bh,046h,00h ; jmp dword ptr [eax*4 + 0x465bfc]
loc_465aff:
mov al, byte ptr [esi + 0DCh]
test al, al
mov eax, offset _ZN11CTheScripts31LocalVariablesForCurrentMissionE
jne short loc_465b11
lea eax, [esi + 03Ch]
loc_465b11:
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + edi*1], cl
jne near ptr def_465AF8
mov ecx, dword ptr [edx]
imul eax, eax, 07C4h
add eax, ecx
mov edi, eax
test edi, edi
je near ptr def_465AF8
and dword ptr [edi + 0474h], 0FF7FFFFFh
cmp byte ptr [esi + 0C9h], 5
jne near ptr def_465AF8
push 8
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_465b78
mov ecx, eax
call near ptr _ZN22CTaskSimpleFinishBrainC2Ev
jmp short loc_465b7a
loc_465b78:
xor eax, eax
loc_465b7a:
push eax
push edi
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr _ZN23CScriptedBrainTaskStore7SetTaskEP4CPedP5CTask
add esp, 8
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_465b9d:
mov al, byte ptr [esi + 0DCh]
test al, al
mov eax, offset _ZN11CTheScripts31LocalVariablesForCurrentMissionE
jne short loc_465baf
lea eax, [esi + 03Ch]
loc_465baf:
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov esi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + esi*1], cl
jne short def_465AF8
mov esi, dword ptr [edx]
imul eax, eax, 019Ch
add eax, esi
test eax, eax
je short def_465AF8
mov ecx, dword ptr [eax + 0140h]
and ecx, 0FFDFFFFFh
or ecx, 0100000h
mov dword ptr [eax + 0140h], ecx
def_465AF8:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
jpt_465AF8:
dd offset loc_465aff
db 09Dh,05Bh,046h,00h,0FFh,05Ah,046h,00h,0FFh,05Ah,046h,00h,09Dh,05Bh,046h,00h
db 0FFh,05Ah,046h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
