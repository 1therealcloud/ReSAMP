.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedAnimation__constructor:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _ZN12CAnimManager12LoadAnimFileEP8RwStreambPA32_Kc:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN20CAnimBlendAssocGroupD2Ev:near
extern _Znwj:near
extern __vector_constructor:near
extern _animationStyleCount:byte
extern _eh_handler_4d5620:near
extern aAnimPed_ifp:byte
extern aS:byte
extern sprintf:near
extern sub_4d3cc0:near
public _ZN12CAnimManager13LoadAnimFilesEv
public loc_4d56b4
.text segment byte public use32 'CODE'
_ZN12CAnimManager13LoadAnimFilesEv:
push -1
push offset _eh_handler_4d5620
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0108h
push esi
push edi
push offset aAnimPed_ifp
lea eax, [esp + 010h]
push offset aS
push eax
call near ptr sprintf
lea ecx, [esp + 018h]
push ecx
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
xor edi, edi
push edi
mov esi, eax
push 1
push esi
call near ptr _ZN12CAnimManager12LoadAnimFileEP8RwStreambPA32_Kc
push edi
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
mov eax, dword ptr ds:[_animationStyleCount]
lea edx, [eax + eax*4]
mov esi, eax
lea eax, [edx*4 + 4]
push eax
call near ptr _Znwj
add esp, 030h
mov dword ptr [esp + 8], eax
cmp eax, edi
mov dword ptr [esp + 0118h], edi
je short loc_4d56b4
push offset _ZN20CAnimBlendAssocGroupD2Ev
push offset CPedAnimation__constructor
push esi
lea edi, [eax + 4]
push 014h
push edi
mov dword ptr [eax], esi
call near ptr __vector_constructor
loc_4d56b4:
mov dword ptr [esp + 0118h], 0FFFFFFFFh
mov dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE], edi
call near ptr sub_4d3cc0
mov ecx, dword ptr [esp + 0110h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 0114h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
