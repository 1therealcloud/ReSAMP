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
extern _ZN9CIplStore8ms_pPoolE:byte
extern aLoadcol:byte
extern sub_4042d0:near
extern sub_404700:near
extern unk_9601f0:byte
extern unk_9615dc:byte
public _ZN9CIplStore21EnsureIplsAreInMemoryERK7CVector
public loc_40541e
public loc_405423
public loc_405460
public loc_4054e5
public loc_4054f9
public loc_405502
public loc_405519
.text segment byte public use32 'CODE'
_ZN9CIplStore21EnsureIplsAreInMemoryERK7CVector:
mov al, byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE]
sub esp, 8
test al, al
jne near ptr loc_405519
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_40541e
push -1
call near ptr _Z13FindPlayerPedi
movzx eax, byte ptr [eax + 02Fh]
add esp, 4
jmp short loc_405423
loc_40541e:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
loc_405423:
cmp eax, dword ptr ds:[_ZN5CGame8currAreaE]
jne near ptr loc_405519
mov eax, dword ptr [esp + 0Ch]
push ebx
push ebp
push esi
push edi
push -1
push eax
call near ptr sub_404700
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
add esp, 8
mov edi, 1
mov ebx, 034h
mov ebp, offset unk_9601f0
jmp short loc_405460
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_405460:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js near ptr loc_405502
mov esi, dword ptr [eax]
add esi, ebx
je near ptr loc_405502
mov cl, byte ptr [esi + 02Fh]
test cl, cl
jne near ptr loc_405502
mov cl, byte ptr [esi + 02Eh]
test cl, cl
je short loc_405502
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [eax]
mov eax, dword ptr [eax + 4]
push 0C33E0000h
lea ecx, [esp + 014h]
push ecx
mov ecx, esi
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
call near ptr sub_4042d0
test al, al
je short loc_4054f9
cmp byte ptr [ebp], 1
je short loc_4054f9
lea edx, [edi + 062A7h]
push 018h
push edx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
mov ecx, offset TheCamera
call near ptr CCamera__GetFadeStage
test eax, eax
jne short loc_4054e5
push eax
push eax
push offset aLoadcol
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager13MessageScreenEPcbb
loc_4054e5:
call near ptr _ZN6CTimer7SuspendEv
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 4
call near ptr _ZN6CTimer6ResumeEv
loc_4054f9:
mov byte ptr [esi + 02Eh], 0
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
loc_405502:
add ebp, 014h
inc edi
add ebx, 034h
cmp ebp, offset unk_9615dc
jl near ptr loc_405460
pop edi
pop esi
pop ebp
pop ebx
loc_405519:
add esp, 8
ret
db 090h,090h,090h
.text ends
end
