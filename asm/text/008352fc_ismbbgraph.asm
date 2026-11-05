.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _x_ismbbtype:near
public __ismbbgraph
.text segment byte public use32 'CODE'
__ismbbgraph:
push 3
push 0117h
push dword ptr [esp + 0Ch]
call near ptr _x_ismbbtype
add esp, 0Ch
ret
.text ends
end
