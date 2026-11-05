.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CSprite2d15nextBufferIndexE:byte
extern _ZN9CSprite2d16nextBufferVertexE:byte
public _ZN9CSprite2d18IsVertexBufferFullEv
public loc_7273bb
.text segment byte public use32 'CODE'
_ZN9CSprite2d18IsVertexBufferFullEv:
cmp dword ptr ds:[_ZN9CSprite2d16nextBufferVertexE], 05FCh
jg short loc_7273bb
cmp dword ptr ds:[_ZN9CSprite2d15nextBufferIndexE], 0FFAh
jg short loc_7273bb
xor eax, eax
ret
loc_7273bb:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
