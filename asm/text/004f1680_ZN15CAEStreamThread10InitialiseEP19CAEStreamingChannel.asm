.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CAETrackLoader10InitialiseEv:near
extern _ZN14CAETrackLoaderC2Ev:near
extern _ZN15CAEStreamThread8MainLoopEPv:near
extern _ZN19CAEStreamingChannel16GetActiveTrackIDEv:near
extern _ZN19CAEStreamingChannel17GetPlayingTrackIDEv:near
extern _Znwj:near
extern __imp__CreateThread@24:byte
extern __imp__InitializeCriticalSection@4:byte
extern __imp__SetThreadPriority@8:byte
extern _eh_handler_4f1680:near
public _ZN15CAEStreamThread10InitialiseEP19CAEStreamingChannel
public loc_4f1722
public loc_4f1724
.text segment byte public use32 'CODE'
_ZN15CAEStreamThread10InitialiseEP19CAEStreamingChannel:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4f1680
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esp + 01Ch]
xor ebx, ebx
mov ecx, edi
mov byte ptr [esi + 010h], 1
mov byte ptr [esi + 011h], bl
mov byte ptr [esi + 012h], bl
mov byte ptr [esi + 015h], bl
mov byte ptr [esi + 016h], bl
call near ptr _ZN19CAEStreamingChannel17GetPlayingTrackIDEv
mov dword ptr [esi + 034h], eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 0Ch]
mov ecx, edi
mov dword ptr [esi + 028h], eax
call near ptr _ZN19CAEStreamingChannel16GetActiveTrackIDEv
mov dword ptr [esi + 030h], eax
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
mov dword ptr [esi + 02Ch], eax
lea eax, [esi + 4]
push eax
push 4
push esi
push offset _ZN15CAEStreamThread8MainLoopEPv
push ebx
push ebx
call dword ptr ds:[__imp__CreateThread@24]
push ebx
push eax
mov dword ptr [esi], eax
call dword ptr ds:[__imp__SetThreadPriority@8]
lea ecx, [esi + 038h]
push ecx
call dword ptr ds:[__imp__InitializeCriticalSection@4]
push 01Ch
mov dword ptr [esi + 8], edi
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 01Ch], eax
cmp eax, ebx
mov dword ptr [esp + 014h], ebx
je short loc_4f1722
mov ecx, eax
call near ptr _ZN14CAETrackLoaderC2Ev
jmp short loc_4f1724
loc_4f1722:
xor eax, eax
loc_4f1724:
mov ecx, eax
mov dword ptr [esp + 014h], 0FFFFFFFFh
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN14CAETrackLoader10InitialiseEv
mov al, byte ptr [esi + 010h]
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h
.text ends
end
