.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN22CRealTimeShadowManagerC2Ev
.text segment byte public use32 'CODE'
_ZN22CRealTimeShadowManagerC2Ev:
mov edx, ecx
xor eax, eax
mov dword ptr [edx + 044h], eax
mov dword ptr [edx + 048h], eax
push edi
mov dword ptr [edx + 04Ch], eax
mov dword ptr [edx + 050h], eax
mov byte ptr [edx], al
mov byte ptr [edx + 1], al
lea edi, [edx + 4]
mov ecx, 010h
rep stosd
mov eax, edx
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
