.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound11SetPositionE7CVector:near
public sub_4f29a0
public loc_4f29e5
public loc_4f29f2
public loc_4f2a25
public loc_4f2a32
.text segment byte public use32 'CODE'
sub_4f29a0:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0A0h]
test ecx, ecx
push edi
mov edi, dword ptr [esp + 01Ch]
je short loc_4f29f2
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ebp
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], edi
call near ptr _ZN8CAESound11SetPositionE7CVector
mov al, byte ptr [esi + 098h]
test al, al
je short loc_4f29e5
mov ecx, dword ptr [esi + 0A0h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 014h], edx
loc_4f29e5:
mov eax, dword ptr [esi + 0A0h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 01Ch], ecx
loc_4f29f2:
mov ecx, dword ptr [esi + 0A4h]
test ecx, ecx
je short loc_4f2a32
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], edi
call near ptr _ZN8CAESound11SetPositionE7CVector
mov al, byte ptr [esi + 098h]
test al, al
jne short loc_4f2a25
mov eax, dword ptr [esi + 0A4h]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 014h], ecx
loc_4f2a25:
mov edx, dword ptr [esi + 0A4h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 01Ch], eax
loc_4f2a32:
pop edi
pop esi
pop ebp
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
