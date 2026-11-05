.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CStreamedScripts14RegisterScriptEPKc
public loc_4706d3
.text segment byte public use32 'CODE'
_ZN16CStreamedScripts14RegisterScriptEPKc:
movzx eax, word ptr [ecx + 0A44h]
mov edx, dword ptr [esp + 4]
shl eax, 5
push esi
lea esi, [ecx + eax*1 + 8]
loc_4706d3:
mov al, byte ptr [edx]
inc edx
mov byte ptr [esi], al
inc esi
test al, al
jne short loc_4706d3
inc word ptr [ecx + 0A44h]
movzx eax, word ptr [ecx + 0A44h]
dec eax
pop esi
ret 4
.text ends
end
