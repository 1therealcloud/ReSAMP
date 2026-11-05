.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtAnimInterpolatorCopy
.text segment byte public use32 'CODE'
_RtAnimInterpolatorCopy:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
push esi
push edi
mov ecx, dword ptr [eax + 02Ch]
lea edi, [eax + 04Ch]
imul ecx, dword ptr [eax + 024h]
mov eax, ecx
lea esi, [edx + 04Ch]
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, 1
and ecx, 3
rep movsb
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
