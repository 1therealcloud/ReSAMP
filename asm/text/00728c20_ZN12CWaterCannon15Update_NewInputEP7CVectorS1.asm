.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CWaterCannon15Update_NewInputEP7CVectorS1_
.text segment byte public use32 'CODE'
_ZN12CWaterCannon15Update_NewInputEP7CVectorS1_:
movsx eax, word ptr [ecx + 4]
inc eax
lea eax, [eax + eax*2]
lea edx, [ecx + eax*4]
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax]
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
movsx eax, word ptr [ecx + 4]
add eax, 021h
lea edx, [eax + eax*2]
lea eax, [ecx + edx*4]
mov edx, dword ptr [esp + 0Ch]
mov esi, dword ptr [edx]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
movsx eax, word ptr [ecx + 4]
mov byte ptr [eax + ecx*1 + 030Ch], 1
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
