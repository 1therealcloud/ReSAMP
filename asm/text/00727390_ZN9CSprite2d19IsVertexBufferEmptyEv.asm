.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CSprite2d16nextBufferVertexE:byte
public _ZN9CSprite2d19IsVertexBufferEmptyEv
.text segment byte public use32 'CODE'
_ZN9CSprite2d19IsVertexBufferEmptyEv:
mov ecx, dword ptr ds:[_ZN9CSprite2d16nextBufferVertexE]
xor eax, eax
test ecx, ecx
sete al
ret
db 090h,090h
.text ends
end
