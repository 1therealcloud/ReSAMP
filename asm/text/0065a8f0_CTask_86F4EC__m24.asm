.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern aTasktreataccide:byte
extern g_ikChainMan:byte
extern sub_659e90:near
public CTask_86F4EC__m24
public loc_65a970
.text segment byte public use32 'CODE'
CTask_86F4EC__m24:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
mov eax, dword ptr [eax]
test eax, eax
je short loc_65a970
test byte ptr [eax + 0470h], 8
jne short loc_65a970
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push edi
mov edi, dword ptr [esp + 0Ch]
push 0
push 0
push 0
push 03F800000h
push 0
mov dword ptr [eax + 0750h], ecx
push 0E8h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 01388h
push eax
push edi
push offset aTasktreataccide
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
push edi
push 0386h
mov ecx, esi
call near ptr sub_659e90
pop edi
pop esi
ret 4
loc_65a970:
mov ecx, dword ptr [esp + 8]
push ecx
push 0C8h
mov ecx, esi
call near ptr sub_659e90
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
