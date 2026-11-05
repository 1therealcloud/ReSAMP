.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTask_86FBB4__m18
public loc_661ed1
public loc_661efe
.text segment byte public use32 'CODE'
CTask_86FBB4__m18:
mov eax, dword ptr [esp + 8]
test eax, eax
push esi
mov esi, ecx
jne short loc_661ed1
or ecx, 0FFFFFFFFh
mov dword ptr [esi + 010h], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 034h], edx
mov dword ptr [esi + 038h], ecx
mov byte ptr [esi + 03Ch], 1
loc_661ed1:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push edi
mov edi, dword ptr [esp + 014h]
push edi
push eax
mov eax, dword ptr [esp + 014h]
push eax
call dword ptr [edx + 018h]
test al, al
pop edi
je short loc_661efe
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], 0
mov byte ptr [esi + 030h], 1
loc_661efe:
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
