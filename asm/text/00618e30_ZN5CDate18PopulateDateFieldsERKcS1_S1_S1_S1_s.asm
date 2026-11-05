.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CDate18PopulateDateFieldsERKcS1_S1_S1_S1_s
.text segment byte public use32 'CODE'
_ZN5CDate18PopulateDateFieldsERKcS1_S1_S1_S1_s:
mov eax, dword ptr [esp + 4]
movzx edx, byte ptr [eax]
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx], edx
movzx edx, byte ptr [eax]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], edx
movzx edx, byte ptr [eax]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], edx
movzx edx, byte ptr [eax]
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 0Ch], edx
movzx edx, byte ptr [eax]
movsx eax, word ptr [esp + 018h]
mov dword ptr [ecx + 010h], edx
mov dword ptr [ecx + 014h], eax
ret 018h
db 090h,090h,090h,090h
.text ends
end
