.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CPedTasks@@QAE@PAVCPed@@@Z
.text segment byte public use32 'CODE'
??0CPedTasks@@QAE@PAVCPed@@@Z:
mov eax, dword ptr [esp + 4]
mov edx, ecx
mov dword ptr [edx + 02Ch], eax
xor ecx, ecx
mov eax, edx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
push edi
xor eax, eax
lea edi, [edx + 014h]
mov ecx, 6
rep stosd
mov eax, edx
pop edi
ret 4
db 090h,090h
.text ends
end
