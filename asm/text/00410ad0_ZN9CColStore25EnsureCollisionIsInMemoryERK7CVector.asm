.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__GetFadeStage:near
extern FrontEndMenuManager:byte
extern TheCamera:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN12CMenuManager13MessageScreenEPcbb:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN9CColStore11ms_pColPoolE:byte
extern aLoadcol:byte
extern sub_4042d0:near
extern sub_4104e0:near
extern unk_95ee04:byte
extern unk_9601dc:byte
public _ZN9CColStore25EnsureCollisionIsInMemoryERK7CVector
public loc_410afe
public loc_410b03
public loc_410b40
public loc_410bba
public loc_410bce
public loc_410bd7
public loc_410bee
.text segment byte public use32 'CODE'
_ZN9CColStore25EnsureCollisionIsInMemoryERK7CVector:
mov al, byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE]
sub esp, 8
test al, al
jne near ptr loc_410bee
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_410afe
push -1
call near ptr _Z13FindPlayerPedi
movzx eax, byte ptr [eax + 02Fh]
add esp, 4
jmp short loc_410b03
loc_410afe:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
loc_410b03:
cmp eax, dword ptr ds:[_ZN5CGame8currAreaE]
jne near ptr loc_410bee
mov eax, dword ptr [esp + 0Ch]
push ebx
push ebp
push esi
push edi
push -1
push eax
call near ptr sub_4104e0
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
add esp, 8
mov edi, 1
mov ebx, 02Ch
mov ebp, offset unk_95ee04
jmp short loc_410b40
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_410b40:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js near ptr loc_410bd7
mov esi, dword ptr [eax]
add esi, ebx
je near ptr loc_410bd7
mov cl, byte ptr [esi + 029h]
test cl, cl
je short loc_410bd7
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [eax]
mov eax, dword ptr [eax + 4]
push 0C2DC0000h
lea ecx, [esp + 014h]
push ecx
mov ecx, esi
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
call near ptr sub_4042d0
test al, al
je short loc_410bce
cmp byte ptr [ebp], 1
je short loc_410bce
lea edx, [edi + 061A8h]
push 018h
push edx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
mov ecx, offset TheCamera
call near ptr CCamera__GetFadeStage
test eax, eax
jne short loc_410bba
push eax
push eax
push offset aLoadcol
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager13MessageScreenEPcbb
loc_410bba:
call near ptr _ZN6CTimer7SuspendEv
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 4
call near ptr _ZN6CTimer6ResumeEv
loc_410bce:
mov byte ptr [esi + 029h], 0
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
loc_410bd7:
add ebp, 014h
inc edi
add ebx, 02Ch
cmp ebp, offset unk_9601dc
jl near ptr loc_410b40
pop edi
pop esi
pop ebp
pop ebx
loc_410bee:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
